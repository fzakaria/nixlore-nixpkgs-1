From: "elikoga" <elikoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: listenOptions doesn't take effec
Date: Thu, 27 Feb 2025 18:47:38 +0000
Message-ID: <383904.c2688817174@nixpkgs.nixlore.dev>
In-Reply-To: <383904@nixpkgs.nixlore.dev>
References: <383904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383904#issuecomment-2688817174
X-GitHub-Login: elikoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changing virtualization.docker.listenOptions is not making into generated dockerd config which always looks the same:

This seems to be intentional, see https://discourse.nixos.org/t/why-might-virtualisation-docker-listenoptions-have-no-effect/60567/3?u=elikoga and https://github.com/NixOS/nixpkgs/blob/88a55dffa4d44d294c74c298daf75824dc0aafb5/nixos/modules/virtualisation/docker.nix#L264 as well as https://docs.docker.com/reference/cli/dockerd/#daemon-socket-option 

> On systemd based systems, you can communicate with the daemon via [systemd socket activation](https://0pointer.de/blog/projects/socket-activation.html), with dockerd -H fd://. Using fd:// works for most setups, but you can also specify individual sockets: dockerd -H fd://3. If the specified socket activated files aren't found, the daemon exits. You can find examples of using systemd socket activation with Docker and systemd in the [Docker source tree](https://github.com/docker/docker/tree/master/contrib/init/systemd/).

Samples of other people's config in the internet seem to indicate that the syntax is supposed to look like this: https://github.com/ciderale/qemu-nixos/blob/b17f1029bde4e508ef52376f25253a1fb4982261/docker-duck.nix#L57-L60

```nix
        listenOptions = [
          "/run/docker.sock"
          "0.0.0.0:2375"
        ];
```

Can you please report wether any of this information allows you to reach docker via something like netcat? Ideally with `nc -v` or something like that
