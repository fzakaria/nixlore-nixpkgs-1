From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-cli: init at 2.0.3
Date: Sun, 06 Apr 2025 03:17:14 +0000
Message-ID: <396467.rc2030023966@nixpkgs.nixlore.dev>
In-Reply-To: <396467.patch.633b315250eb@nixpkgs.nixlore.dev>
References: <396467@nixpkgs.nixlore.dev> <396467.patch.633b315250eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396467#discussion_r2030023966
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mongodb-cli/package.nix b/pkgs/by-name/mo/mongodb-cli/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +      --bash <($out/bin/mongocli completion bash) \
> +      --fish <($out/bin/mongocli completion fish) \
> +      --zsh <($out/bin/mongocli completion zsh)
> +  '';
> +
> +  meta = {
> +    description = "MongoDB CLI enable you to manage your MongoDB via ops manager and cloud manager";
> +    homepage = "https://github.com/mongodb/mongodb-cli";

I have my muscle memory urge to say lets add
```
changelog = "https://www.mongodb.com/docs/mongocli/current/release-notes/#mongodb-cli-${version}";
```

BUT despite them claiming the change log is there (https://github.com/mongodb/mongodb-cli/releases/tag/mongocli%2Fv2.0.3) it seems they didn't publish a change log for this version... I wonder if this would still be a good thing to add, especially because it's just a URI fragment so it wouldn't cause a "broken" link and would let users still see recent changes
