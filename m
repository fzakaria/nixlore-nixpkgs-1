From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 17 Jun 2025 10:43:28 +0000
Message-ID: <388463.rc2151941559@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.0f3e6037500c@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.0f3e6037500c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2151941559
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
> @@ -0,0 +1,220 @@
> [...]
> +    ++ lib.optional withLua "--with-lua";
> +
> +  doCheck = !stdenv.hostPlatform.isDarwin;
> +
> +  meta = with lib; {
> +    homepage = "https://dovecot.org/";
> +    description = "Open source IMAP and POP3 email server written with security primarily in mind";
> +    license = with licenses; [

Instead, do e.g.:

```suggestion
    license = with lib.licenses; [
```
