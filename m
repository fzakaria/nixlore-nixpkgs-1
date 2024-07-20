From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia vaapi drivers accessing wrong device
Date: Sat, 20 Jul 2024 09:59:36 +0000
Message-ID: <324553.c2241068618@nixpkgs.nixlore.dev>
In-Reply-To: <324553@nixpkgs.nixlore.dev>
References: <324553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324553#issuecomment-2241068618
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is the issue but is it to be fixed by nixpkgs/nvidia vaapi/hyprland?

I'm more curious what the intended behavior would be, because if you're displaying from your iGPU then why would decoding video to the memory of your dGPU be the intended behavior? You'd just end up having to copy the data through the system bus anyway.

I'd expect you need to remove the `LIBVA_DRIVER_NAME` and just let libva pick the correct driver, which would be the one for your amdgpu in this case.
