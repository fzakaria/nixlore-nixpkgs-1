From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.9.25 -> 1.9.26
Date: Mon, 21 Oct 2024 11:20:14 +0000
Message-ID: <348780.c2426390507@nixpkgs.nixlore.dev>
In-Reply-To: <348780@nixpkgs.nixlore.dev>
References: <348780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348780#issuecomment-2426390507
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Oh right, this one fails with:
> > ```
> > FAILED: src/libfwupdengine.so.p/fu-engine.c.o
> > gcc -Isrc/libfwupdengine.so.p -Isrc -I../src -I. -I.. -Ilibfwupd -I../libfwupd -Ilibfwupdplugin -I../libfwupdplugin -I/nix/store/maafv8cgs6ykcgpq6pyh4wcx901mr6zf-libarchive-3.7.4-de>
> > ../src/fu-engine.c: In function 'fu_engine_load_metadata_store':
> > ../src/fu-engine.c:4018:41: error: 'SOURCE_VERSION' undeclared (first use in this function); did you mean 'JSON_VERSION'?
> >  4018 |         xb_builder_append_guid(builder, SOURCE_VERSION);
> >       |                                         ^~~~~~~~~~~~~~
> >       |                                         JSON_VERSION
> > compilation terminated due to -Wfatal-errors.
> > ```
> 
> Ah, I had the same error on 2.0.0. It's a missing `#ifdef`, they fixed it in 2.0.0. IIRC, a workaround without patching is to add git to nativeBuildInputs.

Ok, let's just skip to 2.0.0 then.
Can you create a PR ? I didn't go very far personally.
