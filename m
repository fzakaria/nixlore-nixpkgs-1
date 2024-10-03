From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome: fails to initialise vulkan implementation due to missing libvulkan.so.1
Date: Thu, 03 Oct 2024 18:19:08 +0000
Message-ID: <346197.c2392041000@nixpkgs.nixlore.dev>
In-Reply-To: <346197@nixpkgs.nixlore.dev>
References: <346197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346197#issuecomment-2392041000
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally figured out the issue, bundled `libvulkan.so.1` was not working properly.
Replacing it with vulkan loader's libvulkan worked like a charm! Did it like [electron-bin](https://github.com/NixOS/nixpkgs/blob/27e30d177e57d912d614c88c622dcfdb2e6e6515/pkgs/development/tools/electron/binary/generic.nix#L141-L143). Commited part of https://github.com/NixOS/nixpkgs/pull/346215.
