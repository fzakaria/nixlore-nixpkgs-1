From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/encrypted-dns-server: init
Date: Wed, 04 Jun 2025 18:50:12 +0000
Message-ID: <411530.rc2127231365@nixpkgs.nixlore.dev>
In-Reply-To: <411530.rc2121783708@nixpkgs.nixlore.dev>
References: <411530@nixpkgs.nixlore.dev> <411530.rc2121783708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411530#discussion_r2127231365
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/encrypted-dns-server.nix b/nixos/modules/services/networking/encrypted-dns-server.nix
> @@ -0,0 +1,130 @@
> [...]
> +          "~@setuid"
> +          "~@timer"
> +        ];
> +      };
> +    };
> +  };
> +
> +  meta.buildDocsInSandbox = false;

```diff
diff --git a/nixos/modules/services/networking/encrypted-dns-server.nix b/nixos/modules/services/networking/encrypted-dns-server.nix
index 185c8687907a..2ba1223a8dee 100644
--- a/nixos/modules/services/networking/encrypted-dns-server.nix
+++ b/nixos/modules/services/networking/encrypted-dns-server.nix
@@ -15,7 +15,7 @@ in
     settings = lib.mkOption {
       description = ''
         Attrset that is converted and passed as TOML config file.
-        For available params, see: <https://github.com/DNSCrypt/encrypted-dns-server/blob/${pkgs.encrypted-dns-server.version}/example-encrypted-dns.toml>
+        For available params, see: <https://github.com/DNSCrypt/encrypted-dns-server/blob/master/example-encrypted-dns.toml>
       '';
       example = lib.literalExpression ''
         {
@@ -125,5 +125,4 @@ in
       };
     };
   };
-  meta.buildDocsInSandbox = false;
 }
```
This works.
