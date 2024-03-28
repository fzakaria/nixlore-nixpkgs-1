From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Thu, 28 Mar 2024 10:11:25 +0000
Message-ID: <296679.rc1542645403@nixpkgs.nixlore.dev>
In-Reply-To: <296679.patch.427bf67bed80@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev> <296679.patch.427bf67bed80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#discussion_r1542645403
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
> @@ -0,0 +1,154 @@
> [...]
> +          IDM_REVASVC_PASSWORD = "password";
> +          IDM_SVC_PASSWORD = "password";
> +          IDP_ISS = "https://localhost:9200";
> +          OCIS_LDAP_BIND_PASSWORD = "password";
> +          OCIS_SERVICE_ACCOUNT_ID = "foo";
> +          OCIS_SERVICE_ACCOUNT_SECRET = "foo";
> +          OCIS_SYSTEM_USER_API_KEY = "foo";
> +          STORAGE_USERS_MOUNT_ID = "123";

The `cfg.settings` are written to the globally readable nix-store, so we really shouldn't encourage users to put passwords, api keys, secrets, etc in this settings block. 

Maybe you could remove those from the example and add to the description something along the lines of

```
**WARNING**: This config will be writtten to the globally-readable nix store,
so do not include secrets in it. Instead use `services.ocis.environmentFile`.
```
