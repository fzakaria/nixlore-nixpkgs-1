From: "toddmowen" <toddmowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenSearch: opensearch-plugin: opensearch-cli: No such file or directory
Date: Mon, 09 Sep 2024 15:16:58 +0000
Message-ID: <319323.c2338404773@nixpkgs.nixlore.dev>
In-Reply-To: <319323@nixpkgs.nixlore.dev>
References: <319323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319323#issuecomment-2338404773
X-GitHub-Login: toddmowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-posted from #237057: as a workaround, here is an example of adapting the opensearch derivative to (a) fix the "opensearch-cli: No such file or directory" error, and (b) install several plugins.

```
  opensearch-with-plugins = nixpkgs.opensearch.overrideAttrs (old: {
    # Workaround for packaging bug (deleting opensearch-cli breaks opensearch-plugin command)
    installPhase = builtins.replaceStrings ["rm $out/bin/opensearch-cli\n"] [""] old.installPhase;

    postInstall = ''
      # Install some plugins
      $out/bin/opensearch-plugin install analysis-icu analysis-smartcn analysis-kuromoji analysis-stempel
    '';
  });
```
