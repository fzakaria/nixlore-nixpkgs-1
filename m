From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 25.05 oci-containers.containers: Fails to start containers that use Podman in rootless mode.
Date: Mon, 09 Jun 2025 09:04:04 +0000
Message-ID: <410857.c2955150671@nixpkgs.nixlore.dev>
In-Reply-To: <410857@nixpkgs.nixlore.dev>
References: <410857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410857#issuecomment-2955150671
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't have enough log-lines, please share everything from `journalctl -u unit-name`.

That being said, I'm afraid I cannot reproduce: the container doesn't seem to have a long-running process, so it prints its hello world message, stops and systemd tries to restart it until the rate-limit kicks in:

```
vm # [   13.677568] test[972]:
vm # 
vm # [   13.683249] test[972]: Hello from Docker!
vm # 
vm # [   13.684658] test[972]: This message shows that your installation appears to be working correctly.
vm # 
vm # [   13.685575] test[972]:
vm # 
vm # [   13.685823] test[972]: To generate this message, Docker took the following steps:
vm # 
vm # [   13.686382] test[972]:  1. The Docker client contacted the Docker daemon.
vm # 
vm # [   13.686870] test[972]:  2. The Docker daemon pulled the "hello-world" image from the Docker Hub.
vm # 
vm # [   13.687464] test[972]:     (amd64)
vm # 
vm # [   13.687754] test[972]:  3. The Docker daemon created a new container from that image which runs the
vm # 
vm # [   13.689286] test[972]:     executable that produces the output you are currently reading.
vm # 
vm # [   13.689967] test[972]:  4. The Docker daemon streamed that output to the Docker client, which sent it
vm # 
vm # [   13.691370] test[972]:     to your terminal.
vm # 
vm # [   13.691705] test[972]:
vm # 
vm # [   13.691944] test[972]: To try something more ambitious, you can run an Ubuntu container with:
vm # 
vm # [   13.692740] test[972]:  $ docker run -it ubuntu bash
vm # 
vm # [   13.693179] test[972]:
vm # 
vm # [   13.693472] test[972]: Share images, automate workflows, and more with a free Docker ID:
vm # 
vm # [   13.693984] test[972]:  https://hub.docker.com/
vm # 
vm # [   13.694367] test[972]:
vm # 
vm # [   13.694628] test[972]: For more examples and ideas, visit:
vm # 
vm # [   13.695058] test[972]:  https://docs.docker.com/get-started/
vm # 
vm # [   13.695460] test[972]:
vm # 
vm # [   13.696959] podman-test-start[943]: 7f9b9f06ae3d4fc108d1b3fa4025f8e1c35d9a6fd3b56c3fb9af02c44531b5a0
vm # [   13.725549] podman[976]: 2025-06-09 08:59:13.682519844 +0000 UTC m=+0.040769149 container died 7f9b9f06ae3d4fc108d1b3fa4025f8e1c35d9a6fd3b56c3fb9af02c44531b5a0 (image=docker.io/library/hello-world:latest, name=test, PODMAN_SYSTEMD_UNIT=podman-test.service)
vm # [   13.788339] podman[976]: 2025-06-09 08:59:13.745362747 +0000 UTC m=+0.103611773 container remove 7f9b9f06ae3d4fc108d1b3fa4025f8e1c35d9a6fd3b56c3fb9af02c44531b5a0 (image=docker.io/library/hello-world:latest, name=test, PODMAN_SYSTEMD_UNIT=podman-test.service)
vm # [   13.835466] podman-test-pre-stop[988]: time="2025-06-09T08:59:13Z" level=warning msg="The cgroupv2 manager is set to systemd but there is no systemd user session available"
vm # [   13.836751] podman-test-pre-stop[988]: time="2025-06-09T08:59:13Z" level=warning msg="For using systemd, you may need to log in using a user session"
vm # [   13.837787] podman-test-pre-stop[988]: time="2025-06-09T08:59:13Z" level=warning msg="Alternatively, you can enable lingering with: `loginctl enable-linger 1000` (possibly as root)"
vm # [   13.838760] podman-test-pre-stop[988]: time="2025-06-09T08:59:13Z" level=warning msg="Falling back to --cgroup-manager=cgroupfs"
vm # [   13.860951] podman-test-pre-stop[993]: time="2025-06-09T08:59:13Z" level=warning msg="The cgroupv2 manager is set to systemd but there is no systemd user session available"
vm # [   13.862150] podman-test-pre-stop[993]: time="2025-06-09T08:59:13Z" level=warning msg="For using systemd, you may need to log in using a user session"
vm # [   13.862887] podman-test-pre-stop[993]: time="2025-06-09T08:59:13Z" level=warning msg="Alternatively, you can enable lingering with: `loginctl enable-linger 1000` (possibly as root)"
vm # [   13.863775] podman-test-pre-stop[993]: time="2025-06-09T08:59:13Z" level=warning msg="Falling back to --cgroup-manager=cgroupfs"
vm # [   13.911323] podman-test-post-stop[1003]: time="2025-06-09T08:59:13Z" level=warning msg="The cgroupv2 manager is set to systemd but there is no systemd user session available"
vm # [   13.912502] podman-test-post-stop[1003]: time="2025-06-09T08:59:13Z" level=warning msg="For using systemd, you may need to log in using a user session"
vm # [   13.913766] podman-test-post-stop[1003]: time="2025-06-09T08:59:13Z" level=warning msg="Alternatively, you can enable lingering with: `loginctl enable-linger 1000` (possibly as root)"
vm # [   13.914670] podman-test-post-stop[1003]: time="2025-06-09T08:59:13Z" level=warning msg="Falling back to --cgroup-manager=cgroupfs"
vm # [   13.948592] podman-test-post-stop[1008]: time="2025-06-09T08:59:13Z" level=warning msg="The cgroupv2 manager is set to systemd but there is no systemd user session available"
vm # [   13.950071] podman-test-post-stop[1008]: time="2025-06-09T08:59:13Z" level=warning msg="For using systemd, you may need to log in using a user session"
vm # [   13.950820] podman-test-post-stop[1008]: time="2025-06-09T08:59:13Z" level=warning msg="Alternatively, you can enable lingering with: `loginctl enable-linger 1000` (possibly as root)"
vm # [   13.951729] podman-test-post-stop[1008]: time="2025-06-09T08:59:13Z" level=warning msg="Falling back to --cgroup-manager=cgroupfs"
vm # [   13.955945] podman-test-post-stop[1003]: time="2025-06-09T08:59:13Z" level=warning msg="Failed to add pause process to systemd sandbox cgroup: dbus: couldn't determine address of session bus"
vm # [   13.960186] systemd[1]: podman-test.service: Deactivated successfully.
vm # [   13.961301] systemd[1]: podman-test.service: Consumed 393ms CPU time, 75.8M memory peak, 948K written to disk, 42.2K incoming IP traffic, 17.6K outgoing IP traffic.
vm # [   14.311113] systemd[1]: podman-test.service: Scheduled restart job, restart counter is at 1.
vm # [   14.314081] systemd[1]: Starting podman-test.service...
```

Git rev bf817a01f92a8802cb1308d76dbccaeba118894e.
