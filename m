From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Sun, 24 Nov 2024 13:32:16 +0000
Message-ID: <350069.c2496004042@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2496004042
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can reproduce, it's something to do with the avahi daemon. Running the daemon manually makes it work :p

So I did give this a try but OpenComposite is still not picking up the runtime. I have also tried to use the dashboard to see if that help, but from the look of things, its just broken in this implementation. The connection wizard does not work and the dashboard seems to think there's an update
![image](https://github.com/user-attachments/assets/bc28a579-2860-4735-a99a-26e948e9c6ac)

even skipping that the headset will connect then instantly disconnect on the server, but the client says its connected. I'm overall very confused with wivrn.

> Do you have `wivrn.openFirewall` set to true?
And yes I do have this turned on

```nix
{ pkgs, ... }: {
    services.wivrn = {
        enable = true;
        package = pkgs.wivrnupdate-nixpkgs.wivrn;
        openFirewall = true;
        defaultRuntime = true;
        autoStart = true;
        config = {
            enable = true;
            json = {
                # 1.0x foveation scaling
                scale = 1.0;
                # 100 Mb/s
                bitrate = 100000000;
                encoders = [
                    {
                    encoder = "nvenc";
                    codec = "h265";
                    # 1.0 x 1.0 scaling
                    width = 1.0;
                    height = 1.0;
                    offset_x = 0.0;
                    offset_y = 0.0;
                    }
                ];
            };
        };
    };
}
```

I also have monado and envision both enabled in my configs
