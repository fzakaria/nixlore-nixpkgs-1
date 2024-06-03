From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonschema: init at 5.3.1
Date: Mon, 03 Jun 2024 07:50:31 +0000
Message-ID: <306835.rc1623931559@nixpkgs.nixlore.dev>
In-Reply-To: <306835.patch.2d1ac1a64b4c@nixpkgs.nixlore.dev>
References: <306835@nixpkgs.nixlore.dev> <306835.patch.2d1ac1a64b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306835#discussion_r1623931559
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsonschema/package.nix b/pkgs/by-name/js/jsonschema/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "JSON schema compilation and validation";
> +    homepage = "https://github.com/santhosh-tekuri/jsonschema";
> +    changelog = "https://github.com/santhosh-tekuri/jsonschema/releases/tag/v${version}";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ibizaman ];
> +    mainProgram = "jv";

```suggestion
  meta = {
    description = "JSON schema compilation and validation";
    homepage = "https://github.com/santhosh-tekuri/jsonschema";
    changelog = "https://github.com/santhosh-tekuri/jsonschema/releases/tag/v${version}";
    license = lib.licenses.asl20;
    mainProgram = "jv";
    maintainers = with lib.maintainers; [ ibizaman ];
```
https://github.com/NixOS/nixpkgs/issues/208242
