From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Mon, 01 Jul 2024 07:48:08 +0000
Message-ID: <322573.rc1660617784@nixpkgs.nixlore.dev>
In-Reply-To: <322573.rc1660471671@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev> <322573.rc1660471671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#discussion_r1660617784
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
> @@ -457,7 +457,7 @@ final: prev: {
>          version = workerdVersion;
>          src = fetchurl {
>            url = "https://registry.npmjs.org/@cloudflare/workerd-linux-64/-/workerd-linux-64-${workerdVersion}.tgz";
> -          sha512 = "sha512-E8mj+HPBryKwaJAiNsYzXtVjKCL0KvUBZbtxJxlWM4mLSQhT+uwGT3nydb/hFY59rZnQgZslw0oqEWht5TEYiQ==";
> +          sha512 = "sha512-2zDcadR7+Gs9SjcMXmwsMji2Xs+yASGNA2cEHDuFc4NMUup+eL1mkzxc/QzvFjyBck98e92rBjMZt2dVscpGKg==";

OK so I got a start on this, here is a pr into this pr. Once I'm done testing I'll merge into here if this is still open, otherwise I'll make a new one.

https://github.com/dezren39/nixpkgs/pull/1/files

My first roadblock is the not all dependencies are on npm. `@cloudflare/cli` isn't an npm package, it's available in the github repo in `packages/cli`.

https://github.com/cloudflare/workers-sdk/tree/main/packages/cli

```
npm ERR! code E404
npm ERR! 404 Not Found - GET https://registry.npmjs.org/@cloudflare%2fcli - Not found
npm ERR! 404
npm ERR! 404  '@cloudflare/cli@1.1.1' is not in this registry.
npm ERR! 404
npm ERR! 404 Note that you can also install from a
npm ERR! 404 tarball, folder, http url, or git url.
```

I'm not sure how best to resolve this part. I did open an issue with cloudflare/workers-sdk asking if they could add this to npm, but maybe there is some other function or method I could use to resolve this on the nixpkgs side?

https://github.com/cloudflare/workers-sdk/issues/6172

I think the function could resolve this dependency if it was listed using github in the `package.json`, but I'm not entirely clear on that.

I had to add `--legacy-peer-deps` in order to get past an issue where my react version was too new for a dependency, 
```
npm ERR! Found: react@18.3.1
npm ERR! node_modules/react
npm ERR!   dev react@"^18.2.0" from the root project
npm ERR!
npm ERR! Could not resolve dependency:
npm ERR! peer react@"^15.0.0-0 || ^16.0.0-0 || ^17.0.0-0" from @cloudflare/types@6.29.0
npm ERR! node_modules/@cloudflare/types
npm ERR!   dev @cloudflare/types@"^6.18.4" from the root project
```
I'm not sure if there are negative consequences of adding `--legacy-peer-deps` to the npm install command.

I also added `--save-dev` because all the wrangler examples included that flag. This is another one I'm unsure the consequences of. It doesn't seem to make a difference for my current issue, but it may matter once it's actually building.
