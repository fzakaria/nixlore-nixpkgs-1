From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umami: init at 2.19.0; nixos/umami: init
Date: Mon, 10 Feb 2025 10:37:47 +0000
Message-ID: <380249.c2647589279@nixpkgs.nixlore.dev>
In-Reply-To: <380249@nixpkgs.nixlore.dev>
References: <380249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380249#issuecomment-2647589279
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @tecosaur, that helps! There are a few noticeable differences:
- You use the scripts in `node_modules/.bin`, but that doesn't exist in the way we build the package now. Additionally, we run the migrations in the package and not in the module like you are doing :sweat_smile: In my opinion, it makes more sense for the package to work on its own, but let me know if you have a different view;
- You allow specifying the user/group for umami, but it doesn't need any state so I'm just using `DynamicUser` (which still allows for peer auth to the database). Would it make sense to allow a user to be set? I think it would just be adding complexity unnecessarily;
- Same thing for the database name, I'm just assuming it's hardcoded and will let the user handle it themselves (through `DATABASE_URL`) if they want something else;
- Speaking of the database, your module setups the `pg_trgm` and `hstore` extensions, but I can't find this in Umami docs. Are these really needed?
- As for the prisma engine env vars, I tested and it seems only `PRISMA_QUERY_ENGINE_LIBRARY` is needed, so that's why I only set that (in the package). The other variables seem to not be used in production at least;
- As for seeding, upstream doesn't seem to do it, so I left it out;
- You have `after = [ "postgresql.service" ];` which is probably good to add, even though it's working fine for me without.

Let me know if you have a strong opinion on any of these differences, and I'll update my module accordingly :)

PS: I noticed umami supports redis for caching, I can probably add an option to set that up automatically as well.
