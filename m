From: "fifthecho" <fifthecho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to use Filebeat service due to hard-coded default.
Date: Fri, 12 Jan 2024 16:16:12 +0000
Message-ID: <280535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280535
X-GitHub-Login: fifthecho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Filebeat service definition has a hardcoded default of an output to an elasticsearch instance on localhost. If I want to have a filebeat output to logstash, however, the Filebeat service [only supports one output](https://discuss.elastic.co/t/more-than-one-namespace-configured-accessing-output/146646) and with my configured output and the default, the service will not start.



### Steps To Reproduce
Steps to reproduce the behavior:
A configuration of: 
```
services.filebeat = {
    enable = true;
    settings = {
      output = {
        logstash = {
          hosts = ["logstash5044"];
        };
      };
    };
    inputs = {
      journald.id = "everything";
      log = {
        enabled = true;
        paths = [
          "/var/log/*.log"
        ];
      };
    };
```

Generates the following file:
```
{
  "filebeat": {
    "inputs": [
      {
        "id": "everything",
        "type": "journald"
      },
      {
        "enabled": true,
        "paths": [
          "/var/log/*.log"
        ],
        "type": "log"
      }
    ],
    "modules": []
  },
  "output": {
    "elasticsearch": {
      "hosts": [
        "127.0.0.1:9200"
      ]
    },
    "logstash": {
      "hosts": [
        "logstash:5044"
      ]
    }
  }
}

```

and a config of 

```
services.filebeat = {
    enable = true;
    settings = {
      output = {
        logstash = {
          hosts = ["logstash:5044"];
        };
        elasticsearch = {
          hosts = [];
        }
      };
    };
    inputs = {
      journald.id = "everything";
      log = {
        enabled = true;
        paths = [
          "/var/log/*.log"
        ];
      };
    };
  };
```
generates a config of 

```
{
  "filebeat": {
    "inputs": [
      {
        "id": "everything",
        "type": "journald"
      },
      {
        "enabled": true,
        "paths": [
          "/var/log/*.log"
        ],
        "type": "log"
      }
    ],
    "modules": []
  },
  "output": {
    "elasticsearch": {
      "hosts": []
    },
    "logstash": {
      "hosts": [
        "logstash:5044"
      ]
    }
  }
}

```

Neither is a config that Filebeats will accept with an error of
`Exiting: error unpacking config data: more than one namespace configured accessing 'output' (source:'/var/lib/filebeat/filebeat.yml')`

### Expected behavior
There shouldn't be a default so that a valid config file can be generated with an output other than ElasticSearch

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.71, NixOS, 23.11 (Tapir), 23.11.2774.3dc440faeee9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280535
