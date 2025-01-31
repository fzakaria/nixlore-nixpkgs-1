From: "natjw" <natjw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-control-center: takges ages to start up
Date: Fri, 31 Jan 2025 09:05:10 +0000
Message-ID: <376316.c2626701680@nixpkgs.nixlore.dev>
In-Reply-To: <376316@nixpkgs.nixlore.dev>
References: <376316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376316#issuecomment-2626701680
X-GitHub-Login: natjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be vulkan detecting my nvidia gpu and trying to use it, even though I disabled it.
I have worked around this by adding the following line to my nix configuration for now.

```nix
{
  environment.sessionVariables.VK_ICD_FILENAMES = "/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json";
}
```

This works for now but I would still like to figure out why vulkan detects the wrong gpu.
