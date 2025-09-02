From: "Xnyle" <Xnyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Tue, 02 Sep 2025 16:23:47 +0000
Message-ID: <288037.c3246013297@nixpkgs.nixlore.dev>
In-Reply-To: <288037@nixpkgs.nixlore.dev>
References: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037#issuecomment-3246013297
X-GitHub-Login: Xnyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No the above is my config, nothing else, container limits have to be set though as well:

```
apiVersion: v1
kind: Pod
metadata:
  name: hashcat-benchmark-pod
spec:
  containers:
  - name: hashcat-benchmark-container
    image: dizcza/docker-hashcat
    command: ["hashcat", "-d", "2" , "-b"]
    resources:
      requests:
        nvidia.com/gpu-all: "1"
      limits:
        nvidia.com/gpu-all: "1"

```
Actually I reinstalled the whole system again so there can't be anything old hanging around that's not in my config.
What is your log from the daemonset? mine is constantly creating and removing devices, not sure what that s about, but is also reacting to pod creation with extra logs.
