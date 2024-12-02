From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Mon, 02 Dec 2024 07:49:05 +0000
Message-ID: <350069.c2510802043@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2510802043
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you elaborate more on this issue? It sounds rather interesting. Maybe some logs when attempting to connect?

Here is the log of me booting up, connecting in my headset, launching beat saber, closing beat saber, disconnecting from the headset, restarting wivrn (with `systemctl restart --user wivrn`) and doing it again. Beat Saber didn't launch either of those times, steam said it was running and that's it. The headset claims I'm connected, but as you can see in the log I'm immediately disconnecting I think?
[wivrn.log](https://github.com/user-attachments/files/17974349/wivrn.log)

> As far as the `CUDA_TOOLKIT_ROOT_DIR` issue goes, I can't actually tell if it's related to this package or not. I was actually able to recreate this, but it seems to only pop up when you are importing the package with a `callPackage`.

I'm not using `callPackage` anywhere within my configs. This is my entire wivrn config (minus the xdg stuff which is elsewhere). I currently have no other VR software installed, so there should be nothing conflicting with it.

```nix
{ pkgs, ... }: {
    services.wivrn = {
        enable = true;
        package = pkgs.wivrnupdate-nixpkgs.wivrn;   # Use the PR
        openFirewall = true;
        defaultRuntime = true;
        autoStart = true;
        config = {
            enable = true;
            json = {
                # 50 Mb/s
                bitrate = 50000000;
                encoders = [
                    {
                    encoder = "auto";   # Only use nvenc when wivrn builds with cuda
                    codec = "auto";
                    # 1.0 x 1.0 scaling
                    width = 1.0;
                    height = 1.0;
                    offset_x = 0.0;
                    offset_y = 0.0;
                    }
                ];
                application = [ pkgs.wlx-overlay-s ];
            };
        };
    };
}
```
