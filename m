From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam/u2f: implement RFC0042
Date: Fri, 22 Dec 2023 19:34:03 +0000
Message-ID: <276106.rc1435307281@nixpkgs.nixlore.dev>
In-Reply-To: <276106.patch.fcccfb9e48a3@nixpkgs.nixlore.dev>
References: <276106@nixpkgs.nixlore.dev> <276106.patch.fcccfb9e48a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276106#discussion_r1435307281
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1200,33 +1152,108 @@ in
> [...]
> +        example = literalExpression ''
> +          {
> +            authfile = "/etc/u2f_keys";
> +            authpending_file = "";
> +            userpresence = 0;
> +            pinverification = 1;
> +          }
>          '';

```suggestion
        example = {
          authfile = "/etc/u2f_keys";
          authpending_file = "";
          userpresence = 0;
          pinverification = 1;
        };
```

You don't need literalExpression when it's just a simple expression like this, even with sets and lists.
