From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error flushing series: dropping series payload:
Date: Fri, 01 Dec 2023 13:43:51 +0000
Message-ID: <271181.c1836142351@nixpkgs.nixlore.dev>
In-Reply-To: <271181@nixpkgs.nixlore.dev>
References: <271181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271181#issuecomment-1836142351
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ha ty indeed, that seems to fix some things, at least I get cpu usage in dashboard. It still doesn't index journald settings though (used to work, I haven't touched anything).
```
go:93 in Enter) | Scheduling check file_handle with an interval of 15s
go:93 in Enter) | Scheduling check cpu with an interval of 15s
 GetChecksFromConfigs) | Unable to load the check: unable to load any check from config 'agentcrashdetect'
 getChecks) | Unable to load a check from instance of config 'agentcrashdetect': Python Check Loader: unable to import module 'agentcrashdetect': No module named 'agentcrashdetect'; Core Check Loader: Check agentcrashdetect not found in Catalog
:58 in Start) | Starting TCP forwarder on port 10518, with read buffer size: 9000
ansaction/transaction.go:386 in internalProcess) | Successfully posted payload to "https://7-49-0-app.agent.datadoghq.eu/intake/", the agent will only log transaction success every 500 transactions
o:71 in Schedule) | Received a new logs config: myapp
go:93 in Enter) | Scheduling check network:248cae9c790e44e with an interval of 15s
o:74 in Start) | Start tailing journal  default  with id:  journald:default
o:71 in Schedule) | Received a new logs config: journald
go:93 in Enter) | Scheduling check disk:66a2b5cb15d8b158 with an interval of 15s
ders.go:62 in DetectCloudProvider) | Detecting `cloud_provider_account_id` from Azure cloud provider: "dc062d97-7714-464c-a0ef-672509cab5f8"
ders.go:54 in DetectCloudProvider) | Cloud provider Azure detected
:168 in collectOnce) | file provider: collected 20 new configurations, removed 0
8 in Listen) | dogstatsd-udp: starting to listen on 127.0.0.1:8125
in ensureMinWorkers) | Runner 1 added 4 workers (total: 4)
.go:134 in logVersionHistoryToFile) | Cannot write json file: /opt/datadog-agent/run/version-history.json open /opt/datadog-agent/run/version-history.json: no such file or directory
go:114 in logVersionHistoryToFile) | Cannot read /etc/datadog-agent/install_info: open /etc/datadog-agent/install_info: no such file or directory
go:92 in logVersionHistoryToFile) | Cannot read file: /opt/datadog-agent/run/version-history.json, will create a new one. open /opt/datadog-agent/run/version-history.json: no such file or directory
go:488 in startAgent) | GUI server port -1 specified: not starting the GUI.
n fetchAuthToken) | Saved a new authentication token to /etc/datadog-agent/auth_token
n saveAuthToken) | Wrote auth token
```
and the basic command datadog support wont answer if it doesn't work is `agent flare`. It shouts about missing files:
```
omp/core/flare/helpers/builder.go:174 in logError) | error reading file '/etc/datadog-agent/security-agent.yaml' to be copy to 'etc/security-agent.yaml': open /etc/datadog-agent/security-agen>
omp/core/flare/helpers/builder.go:174 in logError) | error reading file '/etc/datadog-agent/system-probe.yaml' to be copy to 'etc/system-probe.yaml': open /etc/datadog-agent/system-probe.yaml>
g/collector/python/datadog_agent.go:131 in LogMessage) | disk:66a2b5cb15d8b158 | (disk.py:135) | Unable to get disk metrics for /run/docker/netns/23d60689a2dc: [Errno 13] Permission denied: '>
g/collector/python/datadog_agent.go:131 in LogMessage) | disk:66a2b5cb15d8b158 | (disk.py:135) | Unable to get disk metrics for /var/lib/docker/overlay2/26305313f024e32d8eaccea982f05d02c429ca>
kg/flare/archive.go:118 in CompleteFlare) | Could not export remote-config state: stat /opt/datadog-agent/run/remote-config.db: no such file or directory
omp/core/flare/helpers/builder.go:174 in logError) | error reading file '/etc/datadog-agent/install_info' to be copy to 'install_info': open /etc/datadog-agent/install_info: no such file or d>
omp/core/flare/helpers/builder.go:174 in logError) | error reading file '/opt/datadog-agent/run/version-history.json' to be copy to 'version-history.json': open /opt/datadog-agent/run/version>
omp/core/flare/helpers/builder.go:174 in logError) | error reading file '/opt/datadog-agent/run/registry.json' to be copy to 'registry.json': open /opt/datadog-agent/run/registry.json: no suc>
ntime/asm_amd64.s:1650 in goexit) | statfs nsfs: permission denied
ntime/asm_amd64.s:1650 in goexit) | statfs overlay: permission denied
```
agent status
```
==========
Logs Agent
==========
    Reliable: Sending compressed logs in HTTPS to agent-http-intake.logs.datadoghq.eu on port 443
    BytesSent: 0
    EncodedBytesSent: 22
    LogsProcessed: 0
    LogsSent: 0
    CoreAgentProcessOpenFiles: 53
    OSFileLimit: 524288


  ============
  Integrations
  ============

  journald
  --------
    - Type: journald
      Status: OK
      Inputs:
        journald:default  
      Bytes Read: 0   
      Pipeline Latency:
        Average Latency (ms): 0
        24h Average Latency (ms): 0
        Peak Latency (ms): 0
        24h Peak Latency (ms): 0
```
configured via nix like this:
```
      users.users.datadog.extraGroups = [
        "systemd-journal"
      ];

      services.datadog-agent.checks.journald.logs = [{ type = "journald"; }];

      services.datadog-agent.extraConfig = {
        logs_enabled = true;
      };
```
Sry I dont intend to turn this into a support thread, it's just I am not sure which part is faulty: the packaging, my config or both. Seeing the number of missing files, the module or the package do seem to miss the installation of some files or the creation of the nix equivalent of the /opt folder.
