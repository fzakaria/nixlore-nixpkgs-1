From: "Celibistrial" <Celibistrial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: init at 0.2.4
Date: Thu, 06 Jun 2024 17:42:32 +0000
Message-ID: <316248.c2153074483@nixpkgs.nixlore.dev>
In-Reply-To: <316248@nixpkgs.nixlore.dev>
References: <316248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316248#issuecomment-2153074483
X-GitHub-Login: Celibistrial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem to be working
```
   ollama = {
      enable = true;
      acceleration = "cuda";
    };
    open-webui = {
      enable = true;
      environment.OLLAMA_API_BASE_URL = "http://localhost:11434";
    };
```
```
× open-webui.service - User-friendly WebUI for LLMs
     Loaded: loaded (/etc/systemd/system/open-webui.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Thu 2024-06-06 23:10:19 IST; 2s ago
   Duration: 6.662s
    Process: 75006 ExecStart=/nix/store/zlk9fvnb6gfa5gbl5v9ibws9jcv30sly-open-webui-0.2.4/bin/open-webui serve --host 127.0.0.1 --port 8080 (code=exited, status=1/FAILURE)
   Main PID: 75006 (code=exited, status=1/FAILURE)
         IP: 8.3K in, 2.3K out
        CPU: 4.464s

Jun 06 23:10:18 hp-pav open-webui[75006]:     os.makedirs(os.path.dirname(blob_path), exist_ok=True)
Jun 06 23:10:18 hp-pav open-webui[75006]:   File "<frozen os>", line 215, in makedirs
Jun 06 23:10:18 hp-pav open-webui[75006]:   File "<frozen os>", line 215, in makedirs
Jun 06 23:10:18 hp-pav open-webui[75006]:   File "<frozen os>", line 215, in makedirs
Jun 06 23:10:18 hp-pav open-webui[75006]:   [Previous line repeated 1 more time]
Jun 06 23:10:18 hp-pav open-webui[75006]:   File "<frozen os>", line 225, in makedirs
Jun 06 23:10:18 hp-pav open-webui[75006]: OSError: [Errno 30] Read-only file system: '/.cache'
Jun 06 23:10:19 hp-pav systemd[1]: open-webui.service: Main process exited, code=exited, status=1/FAILURE
Jun 06 23:10:19 hp-pav systemd[1]: open-webui.service: Failed with result 'exit-code'.
Jun 06 23:10:19 hp-pav systemd[1]: open-webui.service: Consumed 4.464s CPU time, received 8.3K IP traffic, sent 2.3K IP traffic.
```
/var/lib/open-webui/cache is not a read only directory(i can manually create files in that dir)
