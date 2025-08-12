From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: improve scalability - reduce superfluous unit activations
Date: Tue, 12 Aug 2025 14:11:18 +0000
Message-ID: <422076.rc2269994342@nixpkgs.nixlore.dev>
In-Reply-To: <422076.patch.2c111ce34333@nixpkgs.nixlore.dev>
References: <422076@nixpkgs.nixlore.dev> <422076.patch.2c111ce34333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422076#discussion_r2269994342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -165,6 +165,21 @@
> [...]
> +  Units and targets have been reshaped to better support more specific dependency propagation and avoid
> +  superfluously triggering unchanged units:
> +
> +  If a service requires a syntactically valid certificate to start it should now depend on the `acme-{certname}.service` unit.
> +
> +  We now always generate initial self-signed certificates as this drastically simplifies the dependency structure. As a result, the option `security.acme.preliminarySelfsigned` has been removed.
> +
> +  Instead of the previous `acme-finished-{certname}.target`s there are now `acme-order-renew-{certname}` services that will be activated

```suggestion
  Instead of the previous `acme-finished-{certname}.target`s there are now `acme-order-renew-{certname}.service`'s that will be activated
```
That will probably make the change clearer.
