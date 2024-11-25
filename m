From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Mon, 25 Nov 2024 00:24:38 +0000
Message-ID: <350069.c2496448747@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2496448747
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have `config.nixpkgs.cudaSupport` set to true? This will enable build support for Nvenc. I should probably document that somewhere anyways
> 
> You can't really use the dashboard with the WiVRn module since the module configures the server using your nixified json. The false update discrepancy with the client shouldn't be caused by the WiVRn package or module, since we don't configure that, not sure that happened
> 
> As for the OpenComposite issues, that also shouldn't be an issue with this package/module, it is most likely a configuration issue and these can be hard to track. Just make sure that the openvrpaths.vrpaths file is correct (does not reference the SteamVR runtime), it should point to `libopenxr_wivrn.so` somewhere in the Nix store. The WiVRn does temporarily switch the active_runtime.json file at run time so you shouldn't need to worry about that.
> If you still can't get OC to work, I have a home-manager module in another repository (https://github.com/PassiveLemon/lemonake/blob/master/modules/home-manager/steamvr/README.md) that can manage this file, might be worth checking out
> 

Thank you for the help. I managed to get it working under software rendering. For some reason WiVRn just isn't building with cuda support enabled, I've probably messed up a config somewhere, but I happy to be finally understanding how this is mostly working together :)
