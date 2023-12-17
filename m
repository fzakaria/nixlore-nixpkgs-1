From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] angie: init at 1.4.0
Date: Sun, 17 Dec 2023 12:56:13 +0000
Message-ID: <268806.rc1429152043@nixpkgs.nixlore.dev>
In-Reply-To: <268806.patch.b79f1854093a@nixpkgs.nixlore.dev>
References: <268806@nixpkgs.nixlore.dev> <268806.patch.b79f1854093a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268806#discussion_r1429152043
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx-http3.nix b/nixos/tests/nginx-http3.nix
> @@ -1,97 +1,113 @@
> [...]
> -  };
> +builtins.listToAttrs (
> +  builtins.map
> +    (nginxPackage:
> +      {
> +        name = nginxPackage;
> +        value = makeTest {
> +          name = "nginx-http3-${nginxPackage}";

```suggestion
          name = "nginx-http3-${lib.getName nginxPackage}";
```
