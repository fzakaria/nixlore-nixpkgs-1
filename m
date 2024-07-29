From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Mon, 29 Jul 2024 09:45:01 +0000
Message-ID: <322400.c2255477537@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2255477537
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@geekodour maybe it's worth opening a specific issue about nomad + NixOS + Nvidia. However, and without having worked with nomad at all, I see we have:

- `services.nomad.enableDocker`: this sets `virtualisation.docker.enable`.

From what I understand, you can configure Nomad to use the Docker socket, like so:

```
plugin "docker" {
  config {
    endpoint = "unix:///var/run/docker.sock"
    ...
  }
  ...
}
```

You can configure NixOS, so that Docker is able to use the nvidia-container-toolkit to generate the CDI spec, and configure Docker to use the CDI experimental feature:

```
hardware.nvidia-container-toolkit.enable = true;
virtualisation.docker.package = pkgs.docker_25;
...
```

With the previous settings, the docker daemon will be correctly configured to use CDI, and since Nomad is using the Docker socket, so that it should be capable of using GPU's. Now, the only remaining part is how Nomad tells the Docker socket "--device=nvidia.com/gpu=all" when it creates a container using the socket API. Looking at https://github.com/docker/cli/pull/4084/files#diff-e546b85d27f9dbea4fd41e83a58e36bb540bcda3e304355d56c92a119cd5aa2aR568-R575, I assume Nomad needs to pass the `deviceRequests` with something like the following:


```go
[]container.DeviceRequest{
  {
    Driver:    "cdi",
    DeviceIDs: []string{"nvidia.com/gpu=all"},
  },
},
```

I guess this needs to be adapted on the Docker driver for Nomad.
