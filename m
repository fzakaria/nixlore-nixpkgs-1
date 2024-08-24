From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-boot: New /boot data format
Date: Sat, 24 Aug 2024 20:59:21 +0000
Message-ID: <337089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337089
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `systemd-boot-builder.py` script stores information about the profile, generation, and specialisation in the file name of loader entry `.conf` files. This has led to some issues where these names are improperly generated or parsed, e.g. the recent revert of boot counting: #334526.

I suggest a new format for these entry files. There should be a JSON file of a format something like this:

```json
{
  "$profile": {
    "$generation": {
      "entry.conf": "$path_to_entry.conf",
      "files": [
        "$path_to_kernel"
        "$path_to_initrd"
        ...
      ]
    }
  }
}
```

This will make it easier to identify the locations of entry files as well as kernels, initrds, etc. to garbage collect.

When boot counting is reintroduced, the entry file name will refer to the name if it did not have any boot count included.

The entry name becomes arbitrary, giving us slightly better control over sorting.

This JSON file could have an ever-increasing number in its name, so that updates can be atomic without breaking the ability to GC the old one. When updating, make the new JSON file with the higher number, add the new files to the ESP, GC the old files from the ESP, and finally remove the old JSON file with the lower number. This way all the files that could need GC'ing will always have their corresponding JSON file present.

This is just a rough idea. And migration is going to be the tricky part. @alois31 recommended taking inspiration from when lanzaboote had to do something similar:

- The migration: https://github.com/nix-community/lanzaboote/pull/204
- Rewriting thin UKI stubs: https://github.com/nix-community/lanzaboote/pull/302

/cc @JulienMalka @Mic92 @r-vdp @NixOS/systemd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337089
