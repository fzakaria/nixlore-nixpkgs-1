From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Fri, 21 Jun 2024 01:46:20 +0000
Message-ID: <318647.c2181831589@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2181831589
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It could be that our build command is still different from the one that is run on upstream, if they have verbose build logs it'd be good to check the actual command being ran and compare to ours

[This workflow run](https://github.com/Nexus-Mods/NexusMods.App/actions/runs/9584946229) was for the 0.5.2 release. That workflow ran [build-archive](https://github.com/Nexus-Mods/NexusMods.App/actions/runs/9584946229/job/26433276835) and[build-appimage](https://github.com/Nexus-Mods/NexusMods.App/actions/runs/9584946229/job/26433277284) jobs. The former ran the following `dotnet publish` command:

```
dotnet publish "/home/runner/work/NexusMods.App/NexusMods.App/src/NexusMods.App" \
  -r linux-x64 \
  "-p:DefineConstants=INSTALLATION_METHOD_ARCHIVE" \
  -p:Version=0.5.2 \
  --self-contained true \
  -c Release \
  -p:TieredCompilation=true \
  -p:PublishReadyToRun=true \
  -p:PublishSingleFile=true \
  -o "/tmp/KuiperZone.PupNet/com.nexusmods.app-linux-x64-Release-Zip/AppDir/Publish"
```

I don't think the logs are verbose enough for us, though.
