From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bip: 0.8.9 -> 0.9.3
Date: Thu, 30 Nov 2023 21:01:05 +0000
Message-ID: <271248.rc1411256983@nixpkgs.nixlore.dev>
In-Reply-To: <271248.patch.3938d5b1de4c@nixpkgs.nixlore.dev>
References: <271248@nixpkgs.nixlore.dev> <271248.patch.3938d5b1de4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271248#discussion_r1411256983
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/bip/default.nix b/pkgs/applications/networking/irc/bip/default.nix
> @@ -1,44 +1,32 @@
> [...]
> -  # fetch sources from debian, because the creator's website provides
> -  # the files only via https but with an untrusted certificate.
>    src = fetchurl {
> -    url = "mirror://debian/pool/main/b/bip/bip_${version}.orig.tar.gz";
> -    sha256 = "0q942g9lyd8pjvqimv547n6vik5759r9npw3ws3bdj4ixxqhz59w";
> +    # Note that the number behind download is not predictable
> +    url = "https://projects.duckcorp.org/attachments/download/146/bip-0.9.3.tar.gz";
> +    sha256 = "K+6AC8mg0aLQsCgiDoFBM5w2XrR+V2tfWnI8ByeRmOI=";

```suggestion
    hash = "K+6AC8mg0aLQsCgiDoFBM5w2XrR+V2tfWnI8ByeRmOI=";
```

you will also need to use SRI hash representation
