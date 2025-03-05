From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] godot_4{,-mono}: 4.3-stable -> 4.4-stable
Date: Wed, 05 Mar 2025 19:23:10 +0000
Message-ID: <387031.c2701863318@nixpkgs.nixlore.dev>
In-Reply-To: <387031@nixpkgs.nixlore.dev>
References: <387031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387031#issuecomment-2701863318
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe godot_4-export-templates is supposed to be updated in tandem with godot_4, as it references godot_4.version in its construction

Previously this derivation didn't have a name (just "source") because it was setting only `pname` and not `version`.

I changed it to:

```
  pname = "godot-export-templates";
  version = godot_4.version;
```

This means that the output path will change along with the version, and will break the build if the hash is not also updated.
