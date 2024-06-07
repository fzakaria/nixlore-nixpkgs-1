From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixDarwinDylibNames: fix error message output
Date: Fri, 07 Jun 2024 10:01:00 +0000
Message-ID: <273850.r2104146165@nixpkgs.nixlore.dev>
In-Reply-To: <273850@nixpkgs.nixlore.dev>
References: <273850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273850#pullrequestreview-2104146165
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`install_name_tool` is only intended to operate on Mach-O binaries so this seems OK to me. Though I do think this means that if even a single non Mach-O file sneaks in the entire hook fails? Maybe it should still fix all the Mach-O arguments?
