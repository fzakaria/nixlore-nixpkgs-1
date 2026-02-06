From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix-prefetch-scripts: add nix-prefetch-fossil
Date: Fri, 06 Feb 2026 13:22:41 +0000
Message-ID: <407091.c3860426322@nixpkgs.nixlore.dev>
In-Reply-To: <407091@nixpkgs.nixlore.dev>
References: <407091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407091#issuecomment-3860426322
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben I should have actually tried it out instead of just looking at the code, & it does work—however there is room for improvement after trying it out now as merged:

1. `--quiet`
2. add `path` field
3. `date`… *sigh* like many things in Nixpkgs, this name sucks & _should_ have been `datetime`, however the others are reporting datetimes. I see we have a Fossil datetime, but lobbed off the time part probably due to poor naming (just like `url` should be `repository` instead in many places as most VCSs accept more than URLs, or `rev` being used despite Fossil using `Tag | Branch | Check-in` nomenclature).

Compare
```console
$ nix-prefetch-darcs --quiet https://darcs.toastal.in.th/pl-pretty | jq --tab
{
	"repository": "https://darcs.toastal.in.th/pl-pretty",
	"weak-hash": "57acac26c478f6c1b7e4a02ecc015df1c791c6dd",
	"context": "/nix/store/2025hvjcwbzfg31ij1h6lgspq28k7kq9-fetchdarcs-context.txt",
	"date": "2026-01-30T18:02:27Z",
	"path": "/nix/store/xx66jdkb0a9hrb8brnrps7kfqbz3dali-fetchdarcs",
	"sha256": "1cjhmpv02n7w0cnhc82kbi4slblj0hfjvazzdkz75m5rm0z2962f",
	"hash": "sha256-TpgkPqi51HL+bP+rLR0Eki6qSVxTIAYtA/xYAfatULI="
}
```

& 

```console
$ nix-prefetch-git --quiet https://codeberg.org/toastal/test-delete.git | jq --tab
{
	"url": "https://codeberg.org/toastal/test-delete.git",
	"rev": "7654d9ab45d1168c4be6e18d41a84f26a29203fa",
	"date": "2022-06-03T11:23:43+07:00",
	"path": "/nix/store/55bzyw3hbw0bk0x61v3pjs9lfipp164w-test-delete",
	"sha256": "1fkvj8r88ia15pcsy34s9i2sw1dxclnn2a76maji1is95vlkk08z",
	"hash": "sha256-H4E56S5JxxClquYoYS1lvQWuRUyaDK/ZLUFFhDKSe7o=",
	"fetchLFS": false,
	"fetchSubmodules": false,
	"deepClone": false,
	"fetchTags": false,
	"leaveDotGit": false,
	"rootDir": ""
}
```

to

```console
$ nix-prefetch-fossil --url https://pikchr.org/home --rev trunk | jq --tab
… bunch of stuff to stderr
{
	"url": "https://pikchr.org/home",
	"rev": "ec28d04c3ec6fb76c27357fd67306798d49fe58a",
	"date": "2026-01-02",
	"sha256": "1b5xlqj4pcjf0q37jlpqb02irsp64qxp80fsjqnzlp96i843znig",
	"hash": "sha256-L9o/CIomXfotltoBdDsm5uocBVj4UnkGBk6ySySmvaw="
}
```
