From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud28 notify_push requires restart
Date: Sat, 18 May 2024 18:18:31 +0000
Message-ID: <312633.c2118908113@nixpkgs.nixlore.dev>
In-Reply-To: <312633@nixpkgs.nixlore.dev>
References: <312633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312633#issuecomment-2118908113
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have noticed a similar behavior when the module it was introduced. But i was so far happy with the restart situation.

I have played a bit with the situation. I am currently applying the following additional configs to my nextcloud.

```
    systemd = {
      sockets.nextcloud-notify_push = {
        socketConfig = {
          ListenStream = config.services.nextcloud.notify_push.socketPath;
          FlushPending = true;
        };
        wantedBy = [ "sockets.target" ];
      };
      services.nextcloud-notify_push.after = [
        "nextcloud-notify_push.socket"
        "nginx-config-reload.service"
      ];
    };
```
I think the problem is, that notify_push creates the used socket at start, and we are to early executing the ExecStartPost command to configure. 
When we let systemd take care for the socket, i could mitigate that and after that i had problems that my acme certificate reload was running in the mean time.
After adding nginx-config-reload it was able to run on first try after reboot.
You could check if that is also helping on your end and if yes we could check what make sense to use in the module.
