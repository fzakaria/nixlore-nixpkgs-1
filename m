From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Thanos query.replica-label should be type string
Date: Sun, 10 Dec 2023 23:02:22 +0000
Message-ID: <273432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273432
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`services.thanos.query.query.replica-labels` should be of type: list of strings. I typically just set this to `replica` on my deployments:

- https://thanos.io/tip/components/query.md/#deduplication

But I don't understand how I'm suppose to do that with `attribute set of string`.

### Steps To Reproduce

```
  services.thanos.query = {
    enable = true;
    http-address = "0.0.0.0:9090";
    endpoints = [
      "store-api-ip:9090"
    ];
    query.replica-labels = { thing = "replica"; };
  };
```

...which then launches the query component with `--query.replica-label=thing="replica"`.

### Expected behavior

Something more like:

```
  services.thanos.query = {
    enable = true;
    http-address = "0.0.0.0:9090";
    endpoints = [
      "store-api-ip:9090"
    ];
    #query.replica-labels = ["replica"];
    query.replica-labels = ["replica", "rack"];
  };
```

...and then launching with `--query.replica-label="replica" --query.replica-label="rack"`. ?

### Notify maintainers

@anthonyroussel
@basvandijk

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273432
