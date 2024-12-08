From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esphome: Component not found: font
Date: Sun, 08 Dec 2024 14:32:12 +0000
Message-ID: <362193.c2526078636@nixpkgs.nixlore.dev>
In-Reply-To: <362193@nixpkgs.nixlore.dev>
References: <362193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362193#issuecomment-2526078636
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is all due to gflanguages pinning to protobuf<4 for fontbakery.

This will get worse, since the next aioesphomeapi project (required by home-assistant 2024.12.1) brings aioesphomeapi==28.0.0, which wants protobuf>=4.

https://github.com/esphome/aioesphomeapi/commit/6a6ae4a708226ec34364877619ecaf2a6e0b61a0

I guess we"ll go for the python protobuf implementation for now. Preparing a PR in a minute.
