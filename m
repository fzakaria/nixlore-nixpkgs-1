From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oterm: crash when creating new chat with `TypeError: OptionList.add_option() got an unexpected keyword argument 'item'`
Date: Tue, 25 Mar 2025 21:01:49 +0000
Message-ID: <392681.c2752539821@nixpkgs.nixlore.dev>
In-Reply-To: <392681@nixpkgs.nixlore.dev>
References: <392681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392681#issuecomment-2752539821
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix has been released in oterm 0.9.5.

However, when I try to build it, it fails because mcp is too old. I tried setting mcp as relaxDeps but it then errored.

So I tried to upadate mcp, but mcp 1.5.0 (and 1.4.0 also) need uv-dynamic-versioning, which I added to the build-system. Then it complained that git was missing, which I added to the native build inputs. And now it says: `RuntimeError: Error getting the version from source `uv-dynamic-versioning`: This does not appear to be a Git project`. I'm not sure what to do from here.

@FliegendeWurst @SuperSandro2000 may I request your advice / hints ? Thanks.
