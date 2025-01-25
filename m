From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: add extraJsonFile option
Date: Sat, 25 Jan 2025 12:34:33 +0000
Message-ID: <376490.r2574004401@nixpkgs.nixlore.dev>
In-Reply-To: <376490@nixpkgs.nixlore.dev>
References: <376490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376490#pullrequestreview-2574004401
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if we should add or modify any of the assertions

I don't think we can do a lot in that regard since the assertions won't be able to look into the extra json file anyway. When mixing the normal provisioning configuration and the `extraJsonFile` the user will have to ensure that no requirements are violated.

If the assertions get in the way because some critical information (e.g. person defintions) are missing, then you probably won't have a choice but to put more stuff into the extra file.
