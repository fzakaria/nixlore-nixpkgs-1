From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anki-sync-server: do not use unqualified 'cat' in execStart script
Date: Sun, 01 Dec 2024 21:57:14 +0000
Message-ID: <280720.rc1865028152@nixpkgs.nixlore.dev>
In-Reply-To: <280720.rc1864945415@nixpkgs.nixlore.dev>
References: <280720@nixpkgs.nixlore.dev> <280720.rc1864945415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280720#discussion_r1865028152
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/anki-sync-server.nix b/nixos/modules/services/misc/anki-sync-server.nix
> @@ -123,7 +126,7 @@ in {
>          Type = "simple";
>          DynamicUser = true;
>          StateDirectory = name;
> -        ExecStart = "${anki-sync-server-run}/bin/anki-sync-server-run";
> +        ExecStart = anki-sync-server-run;

I'm not using this as I have another work around, but there's a nixosTests, which I've confirmed just now still passes on this.
The generated content in the vm is as follow:
```
$ systemctl cat anki-sync-server | grep ExecStart
ExecStart=/nix/store/a0jsqs67w3az6r49782wp2icvzph8686-anki-sync-server-run
$ head -n 2 /nix/store/a0jsqs67w3az6r49782wp2icvzph8686-anki-sync-server-run 
#!/nix/store/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj-bash-5.2p37/bin/bash
# When services.anki-sync-server.users.passwordFile is set,
```

As confusing as the names are, there's writeShellScript which is directly the script (and can be used directly by running the variable) and writeShellScriptBin which is a regular package.


(But thank you for looking at this one year old PR!)
