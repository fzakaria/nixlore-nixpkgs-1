From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: make auto-refresh run (and work)
Date: Wed, 08 Nov 2023 13:00:01 +0000
Message-ID: <261993.c1801847233@nixpkgs.nixlore.dev>
In-Reply-To: <261993@nixpkgs.nixlore.dev>
References: <261993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261993#issuecomment-1801847233
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe what happens is that the script returns an error (code `2`) if the metadata is already up to date:
```
[root@server:/home/gaetan]# /nix/store/i5zibv8lxbb2br78kd3dphdmnlp84a9b-fwupd-1.9.6/bin/fwupdmgr refresh
Metadata is up to date; use --force to refresh again.

[root@server:/home/gaetan]# echo $?
2
```

We could add the `--force` flag maybe ? Do you want me to make a PR ?
