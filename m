From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Godot: Allow for building games with other dotnet versions
Date: Fri, 11 Jul 2025 02:23:10 +0000
Message-ID: <423252.c3060030868@nixpkgs.nixlore.dev>
In-Reply-To: <423252@nixpkgs.nixlore.dev>
References: <423252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423252#issuecomment-3060030868
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#424209 is what I came up with so far.  It gives a couple of options:

- `godot-mono` is now a wrapper that can be switched to a different sdk without rebuilding everything, using `godot-mono.overrideAttrs { dotnet-sdk = dotnet-sdk_9; }`
- `godot-mono.unwrapped` no longer provides the sdk in a wrapper, so it should use the one from $PATH
