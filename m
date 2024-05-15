From: "Hayajiro" <Hayajiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fix remote development server
Date: Wed, 15 May 2024 09:16:40 +0000
Message-ID: <284857.c2111997242@nixpkgs.nixlore.dev>
In-Reply-To: <284857@nixpkgs.nixlore.dev>
References: <284857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284857#issuecomment-2111997242
X-GitHub-Login: Hayajiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dvtkrlbs I can't confirm the issues you mentioned with neither clion nor rust-rover. Both work just fine over here. The only probable difference is that I'm registering the respective IDEs and then let Gateway take care of starting and stopping instances whenever necessary, instead of starting them manually. Something like this:

```
rm -rf ~${values.username}/.cache/JetBrains/RemoteDev/userProvidedDist/
sudo -u ${values.username} clion-remote-dev-server registerBackendLocationForGateway
sudo -u ${values.username} goland-remote-dev-server registerBackendLocationForGateway
[...]
```
