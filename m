From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: fix fetchDeps null handling
Date: Tue, 16 Jul 2024 17:36:11 +0000
Message-ID: <327590.c2231464454@nixpkgs.nixlore.dev>
In-Reply-To: <327590@nixpkgs.nixlore.dev>
References: <327590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327590#issuecomment-2231464454
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  Retrying 'FindPackagesByIdAsync' for source 'https://azfunc.pkgs.visualstudio.com/e6a70c92-4128-439f-8012-382fe78d6396/_packaging/eb652719-f36a-4e78-8541-e13a3cd655f9/nuget/v3/flat2/xunit.runner.visualstudio/index.json'.
  The SSL connection could not be established, see inner exception.
    Unable to read data from the transport connection: Connection reset by peer.
    Connection reset by peer
```
for example; when I navigate to that JSON file explicitly in a browser, I get:
```
… "message":"Can't find the package 'xunit.runner.visualstudio' in feed 'AzureFunctionsRelease'." …
```

… the penny drops! That's intended, right - there are multiple NuGet feeds and it's pointing out that it can't get xunit from that Azure feed. I withdraw my objection!
