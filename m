From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `pnpmInstallHook`?
Date: Thu, 09 Oct 2025 02:09:25 +0000
Message-ID: <317927.c3383799636@nixpkgs.nixlore.dev>
In-Reply-To: <317927@nixpkgs.nixlore.dev>
References: <317927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317927#issuecomment-3383799636
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Here are my thoughts on adding another builder,
> > I think there should be one builder that has the support for `deno`, `bun`, `yarn`, and etc called `buildNodePackage` as adding another builder is kinda adding a builder when instead you could combine it into one and keep it simple(kiss rule). but this would be good as if there is a new package manager you can just add support into the builder rather than creating a whole builder.
> 
> I like the idea except for one thing: calling it "Node", when it includes Bun and Deno support. And not all JS projects are targeting Node necessarily. You could utilize Nix to package your application and publish to Cloudflare Workers if you really want, even if just for the assurances you get from Nix.
> 
> Deno and Bun both provide their own stdlib agnostic of Node.js; you could host an production application backed by Deno or Bun without any reference to Node.js at all. They do provide a certain degree of compatibility with `node:*` modules but it's not required.
> 
> Focusing on the package manager and having a corresponding default runtime (so you could e.g. build a TypeScript project with Bun then run it with Node.js if you choose to override the entry point behavior) is closer to what I'd expect. So `buildYarnPackage`, `buildPnpmPackage`, `buildDenoPackage`, etc.
> 
> The ultimate wrapper to all of these builders might be `buildJsPackage`. A lot could be determined from the existence of files in the package. This is similar to what dream2nix is providing but an option directly in nixpkgs is always welcome.
> 
> Considering there are some of these in nixpkgs today, this wrapper could be introduced already, but the more builders the better. I'd much rather have a formal `buildPnpmPackage` over a `buildJsPackage` if it only supported npm and yarn. The convenience wrapper can follow after the JS ecosystem is sufficiently supported.
> 
> I am aware of a bun2nix project which does require a transformation step to generate a `bun.nix` file but I know there's at least work there. Not as familiar with Deno, just due to exposure as work moreso with Bun.

~~I like this idea, however there is a lot of changes to be done with packages naming pnpm, node, bun and etc.~~

~~Pnpm & Yarn: the fetch and config hooks would have to change to `javascript.buildJsPackage` and there is thousand of packages on nixpkgs that use fetch and config hooks.~~
~~Bun: this is achievable I can redo my pr to bun to do the `javascript.buildJsPackage`.~~
~~Deno: I am not sure about this I haven't touched it.~~

I love this idea although it might be better to unify it in the `buildNpmPackage` which will be moved to `javascript.buildNpmPackage`.

CC @NixOS/node For opinion and potential approval for a tracking issue.
