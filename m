From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documenso cannot be started on NixOS
Date: Sun, 28 Jan 2024 07:50:45 +0000
Message-ID: <284354.c1913492582@nixpkgs.nixlore.dev>
In-Reply-To: <284354@nixpkgs.nixlore.dev>
References: <284354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284354#issuecomment-1913492582
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd love to help with this, although I'm not very familiar with the NPM ecosystem, and any issues I open may be poorly framed as a consequence. Upstream's documentation on 'development running' is pretty similar to our use case of grabbing the files, selecting the important ones, and eventually calling `nix run` -- so maybe that's a good starting point? The README.md instructs you to copy the `.env.example` file to `.env`, and possibly edit it with whatever configuration you want. I was wondering, why does that step seem to not show up in the [default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/documenso/default.nix)?

(Apologies if this is a red herring. As I said, I'm pretty unfamiliar with the NPM ecosystem.)

I'm also not sure what the difference is between `npm start dx` and `npm start run`, but I assume it's some sort of build/run script target similar to make?

I'm going to go ahead and try to prepare it standalone environment, and see what happens.

Edit:

So, I've done some experimenting, reread the README -- and am currently running through _approximately_ what I think is happening in `buildNpmPackage`, _except_ with doing cp'ing `.env`. I successfully recreated the `prisma` issue mentioned in the `preBuild`. I tried using a version of `prisma` pinned at the same `nixpkgs` version, but I get a Prisma schema error, like so:

```
Environment variables loaded from .env
prisma:warn We could not find your Prisma schema at `prisma/schema.prisma`.
If you have a Prisma schema file in a custom path, you will need to run
`prisma generate --schema=./path/to/your/schema.prisma` to generate Prisma Client.
If you do not have a Prisma schema file yet, you can ignore this message
```

This can be corrected with: `prisma generate --schema=packages/prisma/schema.prisma`

Using `npm run build:web` followed by `npm run dev` then gives us this:

![image](https://github.com/NixOS/nixpkgs/assets/28266167/9cedf57a-4b35-49c4-a8c0-1d4318f224f5)

Which I _think_ is either progress, or is making things worse. Anyway, that's about where I ran out of time for tonight. :P
