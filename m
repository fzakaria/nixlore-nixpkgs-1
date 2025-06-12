From: "vaavaav" <vaavaav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autenticacao-gov-pt-bin: init at 13.3.3
Date: Thu, 12 Jun 2025 15:11:33 +0000
Message-ID: <414318.rc2143024371@nixpkgs.nixlore.dev>
In-Reply-To: <414318.rc2142722695@nixpkgs.nixlore.dev>
References: <414318@nixpkgs.nixlore.dev> <414318.rc2142722695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414318#discussion_r2143024371
X-GitHub-Login: vaavaav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix b/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +  unpackPhase = ''
> +    ostree init --repo=pteid --mode=archive-z2
> +    ostree static-delta apply-offline --repo=pteid ${src}
> +    ostree checkout --repo=pteid -U $(echo pteid/objects/*/*.commit | sed -E "s/.*\/([^\/]+)\/([^\/]+)\.commit$/\1\2/") pteid_out
> +  '';
> +
> +  desktopItem = makeDesktopItem {
> +    name = pname;

The thing is, why would I repeat the same name four times in the code? Or the problem is explicitly with `pname`? If that's so, does it make sense to instead use a variable and then proceed like:

```
pname = packageName;

...

desktopItem = makeDesktopItem {
   name = packageName;
...
```
