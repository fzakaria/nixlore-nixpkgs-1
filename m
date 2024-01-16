From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Tue, 16 Jan 2024 13:06:55 +0000
Message-ID: <278969.rc1453403109@nixpkgs.nixlore.dev>
In-Reply-To: <278969.rc1452512821@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev> <278969.rc1452512821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#discussion_r1453403109
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix

Okay, I was able to make [LocalAI](https://github.com/mudler/LocalAI) work just fine with podman and CDI. I removed the ldcache hook, it's not really mandatory. I did a couple of approaches with this:

1. Improve the `update-ldcache` subcommand of nvidia-container-toolkit [by adding `-n` to `ldconfig` call](https://github.com/NVIDIA/nvidia-container-toolkit/blob/main/cmd/nvidia-ctk/hook/update-ldcache/update-ldcache.go#L90). This made this command succeed along with a change to point to an existing ldconfig in the nix store.

2. Delete the `update-ldcache` hook and add a CDI hook that alters the `LD_LIBRARY_PATH` envvar, like so:

```
    {
      "name": "0",
      "containerEdits": {
        "env": [
          "LD_LIBRARY_PATH=/nix/store/l543ki4i4z56gc9gx5p4qzna2m24aywr-nvidia-x11-545.29.06-6.1.72/lib:$LD_LIBRARY_PATH"
        ],
        "deviceNodes": [
          {
            "path": "/dev/nvidia1"
    ...
```

I'm feeling more positive about the second option; I think is probably less brittle. This means ditching the first option and never needing to call to `update-ldcache` on the container root. When I'm happy with the changes I can share with you.

Also, do you know if we could create a mechanism that generates a CDI spec by calling to `nvidia-ctk cdi generate` on boot, and writes the result with our modifications on `/etc/cdi/nvidia.yaml`? I think a systemd unit that performs this on boot would be ideal.

WDYT?
