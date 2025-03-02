From: "ZeroEcks" <ZeroEcks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencv/digikam: OpenCV modification to protobuf has disabled protobuf and broken facial recognition in digikam
Date: Sun, 02 Mar 2025 08:25:46 +0000
Message-ID: <386327.c2692618949@nixpkgs.nixlore.dev>
In-Reply-To: <386327@nixpkgs.nixlore.dev>
References: <386327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386327#issuecomment-2692618949
X-GitHub-Login: ZeroEcks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right after posting I have worked out how to use hydra :)

[This is the first build where the error occurs, we can see the new log line](https://hydra.nixos.org/build/290441151)

```
-- CMAKE_CXX_STANDARD=11 is too old to support protobuf(29.3.0) and/or abseil-cpp. Use C++17 or later. Turning HAVE_PROTOBUF off
```

This is the root cause. We now need to ensure that protobuf is built with C++17.
