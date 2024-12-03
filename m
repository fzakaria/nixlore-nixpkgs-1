From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: toolong crashes on startup
Date: Tue, 03 Dec 2024 19:57:23 +0000
Message-ID: <360671.c2515428041@nixpkgs.nixlore.dev>
In-Reply-To: <360671@nixpkgs.nixlore.dev>
References: <360671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360671#issuecomment-2515428041
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably this is because toolong requires an older version of textual. In 0.61.0 `namespace_bindings` was removed:

https://github.com/Textualize/textual/blob/main/CHANGELOG.md

```
Breaking change: Renamed App.namespace_bindings to active_bindings
```

toolong hasn't been updated for a while it seems, but there is a PR that should fix it:

https://github.com/Textualize/toolong/pull/63
