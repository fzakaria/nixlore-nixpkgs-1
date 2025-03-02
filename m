From: "Naitrate" <Naitrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub: Vulkan unavailable in projects regardless of forcing it with launch parameters or adjusting project settings
Date: Sun, 02 Mar 2025 03:14:54 +0000
Message-ID: <386291.c2692533767@nixpkgs.nixlore.dev>
In-Reply-To: <386291@nixpkgs.nixlore.dev>
References: <386291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386291#issuecomment-2692533767
X-GitHub-Login: Naitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So an update on this, I found out that you could do these two commands from the terminal to get Vulkan working in Unity:

```
export LD_LIBRARY_PATH=$(nix eval --raw 'github:NixOS/nixpkgs/nixpkgs-unstable#vulkan-loader.outPath')/lib:$LD_LIBRARY_PATH
unityhub
```

From what I see, adding ``vulkan-loader`` to the libraries list of the package would solve the issue.
