From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trakkr: init at 0.1.7
Date: Tue, 25 Mar 2025 18:00:52 +0000
Message-ID: <386708.c2752106504@nixpkgs.nixlore.dev>
In-Reply-To: <386708@nixpkgs.nixlore.dev>
References: <386708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386708#issuecomment-2752106504
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well since it has been weeks without any answer from upstream, i think a patch is the best solution for now.

One easy and user changeable solution would be to patch https://github.com/skybreakdigital/trakkr-app/blob/4d01b27e31b2c994b647e383b52904cafcb48662/electron/events/journal.js#L9 like this:
Before:
```
process.env.HOME || process.env.USERPROFILE || '',
```

After:
```
process.env.HOME || process.env.USERPROFILE || '',
process.env.CUSTOM_JOURNAL_LOCATION,
```

And than add CUSTOM_JOURNAL_LOCATION in the package and default it to the steam location. 
```nix
env.CUSTOM_JOURNAL_LOCATION = ".local/share/Steam/steamapps/compatdata/359320/pfx/drive_c/users/steamuser/";
```

This way, it will work for most people, but for people that dont use steam or dont use the default location with steam can just add the CUSTOM_JOURNAL_LOCATION env var to their desktop file or general enviroment, and it should work like that until there is an upstream fix. 

For that you can use something like the following:
```
substituteInPlace $out/bin/solo5-virtio-mkimage \
      --replace-fail "/usr/lib/syslinux" "${syslinux}/share/syslinux" \
      --replace-fail "/usr/share/syslinux" "${syslinux}/share/syslinux" \
      --replace-fail "cp " "cp --no-preserve=mode "
```
(Example taken from: https://nixos.org/manual/nixpkgs/unstable/#ssec-stdenv-dependencies-overview-example)
