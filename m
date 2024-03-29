From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardware acceleration for Chromium fails while Vulkan and VA-API are available
Date: Fri, 29 Mar 2024 17:17:40 +0000
Message-ID: <299773.c2027513942@nixpkgs.nixlore.dev>
In-Reply-To: <299773@nixpkgs.nixlore.dev>
References: <299773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299773#issuecomment-2027513942
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be resolved by #293063 which fixes the ANGLE vulkan loader.

Running `nixos-unstable` chromium with the `VK_LOADER_DEBUG=driver` environment variable shows it does not find any icds, which leads me to think it is using the unpatched ANGLE vulkan loader.
