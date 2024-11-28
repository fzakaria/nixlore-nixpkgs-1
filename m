From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steamvr: init
Date: Thu, 28 Nov 2024 21:43:41 +0000
Message-ID: <341095.rc1862707511@nixpkgs.nixlore.dev>
In-Reply-To: <341095.patch.972b1348dad9@nixpkgs.nixlore.dev>
References: <341095@nixpkgs.nixlore.dev> <341095.patch.972b1348dad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341095#discussion_r1862707511
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsteam/default.nix b/pkgs/build-support/fetchsteam/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +runCommand name
> +  {
> +    nativeBuildInputs = [ depotdownloader ];
> +
> +    env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
> +
> +    outputHash = hash;

```suggestion
    inherit outputHash outputHashAlgo;
```
