From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust debug symbols don't work on aarch64-darwin
Date: Wed, 10 Jul 2024 23:19:32 +0000
Message-ID: <262131.c2221689092@nixpkgs.nixlore.dev>
In-Reply-To: <262131@nixpkgs.nixlore.dev>
References: <262131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262131#issuecomment-2221689092
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... an awfully silly workaround to the whole ordeal seems to be `nativeBuildInputs = [ keepBuildTree ];`, which just keeps those build files lingering around so that the resulting binary can happily reference its debug information in place.
