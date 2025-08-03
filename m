From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dangerzone: init at 0.9.1
Date: Sun, 03 Aug 2025 22:00:47 +0000
Message-ID: <405920.c3148725999@nixpkgs.nixlore.dev>
In-Reply-To: <405920@nixpkgs.nixlore.dev>
References: <405920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405920#issuecomment-3148725999
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run into an issue but this might just be an issue in the container upstream, trying to convert a PDF into a safe PDF.

```
[INFO] > /run/current-system/sw/bin/podman run --log-driver none --security-opt no-new-privileges --userns nomap --security-opt seccomp=/nix/store/z4qs462l82yisbrlv593hal7jibzbx7l-dangerzone-0.9.1/share/dangerzone/seccomp.gvisor.json --cap-drop all --cap-add SYS_CHROOT --security-opt label=type:container_engine_t --network=none -u dangerzone --rm -i --name dangerzone-doc-to-pixels-vmCPLf dangerzone.rocks/dangerzone:20250707-0.9.1-rc2-0-ge40c85a /usr/bin/python3 -m dangerzone.conversion.doc_to_pixels
[ERROR] [doc vmCPLf] 0% Could not start a disposable qube for the file conversion. More information should have shown up on the top-right corner of your screen.
[DEBUG] Marking doc vmCPLf as 'failed'
```

This is the container tag `20250707-0.9.1-rc2-0-ge40c85a` that was used.

EDIT : I also believe you should set due to the fact that there is a container that is pulled from upstream `sourceProvenance = [ lib.sourceTypes.binaryNativeCode ]`

This package will also fail if podman is not enabled on the host, I haven't tested if `virtualisation.podman.enable = false`, what happens, I will do so later and report on it in a follow up comment.
