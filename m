From: "ebr" <ebr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] AMD GPUs and NixOS - 'Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)'.
Date: Sun, 27 Oct 2024 01:15:37 +0000
Message-ID: <343806.c2439790943@nixpkgs.nixlore.dev>
In-Reply-To: <343806@nixpkgs.nixlore.dev>
References: <343806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343806#issuecomment-2439790943
X-GitHub-Login: ebr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix suggested in https://github.com/signalapp/Signal-Desktop/issues/6855 worked for me on Framework16, which has an integrated AMD Phoenix1 GPU.

```
export LIBVA_DRIVER_NAME="vdpau"
```

downgrading or uninstalling `mesa-va-drivers` did _not_ work.
same linked issue suggests this _might be_ also related to ROCm being installed. But I have not uninstalled it to verify.
