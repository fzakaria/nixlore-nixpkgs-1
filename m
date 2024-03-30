From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Sat, 30 Mar 2024 15:36:07 +0000
Message-ID: <294641.c2028129995@nixpkgs.nixlore.dev>
In-Reply-To: <294641@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#issuecomment-2028129995
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tymscar I don't have NVIDIA anymore, but when I did it was enough to use the `cudaSupport` [flag](https://github.com/NixOS/nixpkgs/blob/d8fe5e6c92d0d190646fb9f1056741a229980089/pkgs/servers/sunshine/default.nix#L44) either globally or overridden for this specific package to enable support -- not thinking it should be necessary at the module level. Thinking you could just use the `package` option to do something like this

```
services.sunshine.package = pkgs.sunshine.override { cudaSupport = true; };
```

For what it's worth I don't think `nvenc` used to require `cudaSupport`, but it's been awhile since I used Sunshine with NVIDIA so not sure the current state of things.
