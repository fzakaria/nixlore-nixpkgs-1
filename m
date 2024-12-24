From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notion-app: init at 4.2.0
Date: Tue, 24 Dec 2024 11:41:43 +0000
Message-ID: <367650.rc1896679232@nixpkgs.nixlore.dev>
In-Reply-To: <367650.rc1896345324@nixpkgs.nixlore.dev>
References: <367650@nixpkgs.nixlore.dev> <367650.rc1896345324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367650#discussion_r1896679232
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notion-app/update/update.mjs b/pkgs/by-name/no/notion-app/update/update.mjs
> @@ -0,0 +1,87 @@
> [...]
> + */
> +async function getInfo(liveCheckFile) {
> +  const url = /** @type {const} */ (`${BASE_URL}${liveCheckFile}`);
> +  const response = await fetch(url);
> +  /** @type {LiveCheckInfo} */
> +  const { version, path, sha512 } = JSON.parse(
> +    child_process
> +      .execSync(`yq eval --output-format=json`, {

Not in the standard lib AFAIK. Yeah, it's a little weird but I think it's fine.
