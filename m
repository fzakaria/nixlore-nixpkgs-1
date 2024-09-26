From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hardware.nvidia-container-toolkit.enable` doesn't work with Jetson devices
Date: Thu, 26 Sep 2024 21:53:05 +0000
Message-ID: <344729.c2378004765@nixpkgs.nixlore.dev>
In-Reply-To: <344729@nixpkgs.nixlore.dev>
References: <344729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344729#issuecomment-2378004765
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not familiar with the Jetson devices, as I don't have one. I can see `/dev/nvidiactl` in the listing though.

No worries, I have hardware access and I can work on this, just making the issue so we are all tracking :)

> > IMO, this work should be integrated with the nvidia-container-toolkit module in order to get this working OOTB.
> 
> What are the arguments that make the difference in this case?

IIRC, Jetson support for CDI requires running NVIDIA's tooling in "CSV" mode, which is just a mode of operation where the files, char devices, etc that need to be passed through to the container are encoded in a CSV file they ship in their BSP rather than dynamically discovering these files at runtime.
