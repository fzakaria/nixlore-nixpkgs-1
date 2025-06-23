From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: add `nextcloud.nginx.enableFastcgiRequestBuffering` option
Date: Mon, 23 Jun 2025 12:56:23 +0000
Message-ID: <419120.rc2161561856@nixpkgs.nixlore.dev>
In-Reply-To: <419120.patch.0a4c03ed81dc@nixpkgs.nixlore.dev>
References: <419120@nixpkgs.nixlore.dev> <419120.patch.0a4c03ed81dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419120#discussion_r2161561856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -983,6 +983,23 @@ in
> [...]
> +          an unspecified `Content-Length`. Without request buffering for these requests,
> +          Nextcloud will create files with zero bytes length as described in
> +          [nextcloud/server#7995](https://github.com/nextcloud/server/issues/7995).
> +
> +          ::: {.note}
> +            Please keep in mind that upstream suggests to not enable this as it might
> +            lead to timeouts on large files being uploaded as described in the
> +            [administrator manual](https://docs.nextcloud.com/server/latest/admin_manual/configuration_files/big_file_upload_configuration.html#nginx).

```suggestion
          Please keep in mind that upstream suggests to not enable this as it might
          lead to timeouts on large files being uploaded as described in the
          [administrator manual](https://docs.nextcloud.com/server/latest/admin_manual/configuration_files/big_file_upload_configuration.html#nginx).
```
I suspect that this renders otherwise wrong
