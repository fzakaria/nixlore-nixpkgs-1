From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/quickwit: init
Date: Sat, 04 May 2024 02:40:20 +0000
Message-ID: <307808.rc1589860666@nixpkgs.nixlore.dev>
In-Reply-To: <307808.patch.5d6a2be328cf@nixpkgs.nixlore.dev>
References: <307808@nixpkgs.nixlore.dev> <307808.patch.5d6a2be328cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307808#discussion_r1589860666
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/quickwit.nix b/nixos/tests/quickwit.nix
> @@ -0,0 +1,18 @@
> [...]
> +    };
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("quickwit.service")
> +    machine.wait_for_open_port(7280)
> +
> +    machine.succeed('curl --fail http://localhost:7280/api/v1/version')

If possible, extend the test by something that does some serious functionality testing.

I contribute this for it:

`example-server-logs-index.yaml`

```yaml
version: 0.7
index_id: example_server_logs
doc_mapping:
  mode: dynamic
  field_mappings:
    - name: datetime
      type: datetime
      fast: true
      input_formats:
        - iso8601
      output_format: iso8601
      fast_precision: seconds
      fast: true
    - name: git
      type: text
      tokenizer: raw
    - name: hostname
      type: text
      tokenizer: raw
    - name: level
      type: text
      tokenizer: raw
    - name: message
      type: text
    - name: location
      type: text
    - name: source
      type: text
  timestamp_field: datetime
  
search_settings:
  default_search_fields: [message]

indexing_settings:
  commit_timeout_secs: 10
```

`example-server-logs.json`

```json
{"datetime":"2024-05-04T02:36:41.017674444Z","git":"e6e1f087ce12065e44ed3b87b50784e6f9bcc2f9","hostname":"machine-1","level":"Info","message":"Got exception processing request: HTTP 404","location":"path/to/server.c:6444:32","source":""}
{"datetime":"2024-05-05T02:36:41.017674444Z","git":"e6e1f087ce12065e44ed3b87b50784e6f9bcc2f9","hostname":"machine-1","level":"Info","message":"Got exception processing request: HTTP 404","location":"path/to/server.c:6444:32","source":""}
{"datetime":"2024-05-06T02:36:41.017674444Z","git":"e6e1f087ce12065e44ed3b87b50784e6f9bcc2f9","hostname":"machine-2","level":"Info","message":"Got exception processing request: HTTP 404","location":"path/to/server.c:6444:32","source":""}
```

```sh
# Create index
QW_CONFIG=$PWD/quickwit.yaml quickwit index create --index-config example-server-logs-index.yaml

# Ingest
QW_CONFIG=$PWD/quickwit.yaml quickwit tool local-ingest --index example_server_logs --input-path example-server-logs.json

# Search
QW_CONFIG=$PWD/quickwit.yaml quickwit index search --index example_server_logs --max-hits 3 --query "exception"
```

We should make the query with both the CLI, and with `curl`.
