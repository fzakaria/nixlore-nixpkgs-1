From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Tue, 09 Jul 2024 12:13:38 +0000
Message-ID: <299309.rc1670419911@nixpkgs.nixlore.dev>
In-Reply-To: <299309.rc1659022308@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev> <299309.rc1659022308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#discussion_r1670419911
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
> @@ -156,18 +155,12 @@ let
> [...]
>              server = {
> -              host = mkOption {
> +              address = mkOption {
>                  type = types.str;
> -                default = "localhost";
> -                example = "0.0.0.0";
> +                default = "tcp://:9091/";
> +                example = "unix:///var/run/authelia.sock";

I'll reply in this thread, in order to avoid spamming the main thread more ...

```
I can obviously write in the file using sudo -u authelia echo test > /var/log/authelia/authelia.log and read it in the same way.
```

I think the usual way to do this within a nixos module is `systemd.tmpfiles.rules`.

If that still doesn't work let's take this elsewhere and let's try to keep this PR focussed on the out-of-box config + stuff that was verified to work before, please.
