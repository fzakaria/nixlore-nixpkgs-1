From: =?utf-8?q?Carl_Thom=C3=A9?= <carlthome@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.skypilot: 0.8.1 -> 0.10.0
Date: Tue, 15 Jul 2025 14:18:45 +0000
Message-ID: <425446.patch.f7864bb0a7d0@nixpkgs.nixlore.dev>
In-Reply-To: <425446@nixpkgs.nixlore.dev>
References: <425446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425446/commits/f7864bb0a7d0ede858ed8f9a16574416d1fdf813
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skypilot/package.nix | 170 +++++++++++++++++++++++++--
 1 file changed, 159 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/sk/skypilot/package.nix b/pkgs/by-name/sk/skypilot/package.nix
index 1a081673ed48..1b9710417630 100644
--- a/pkgs/by-name/sk/skypilot/package.nix
+++ b/pkgs/by-name/sk/skypilot/package.nix
@@ -6,45 +6,190 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "skypilot";
-  version = "0.8.1";
+  version = "0.10.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "skypilot-org";
     repo = "skypilot";
     tag = "v${version}";
-    hash = "sha256-jLjYsBkb5Tba3q/mdqCWK04FLg0pEdHyZH3vuMIP6tg=";
+    hash = "sha256-HOguSCe9YbmAqvZCiUHOeNIWH4DofmrxWoW8yDSCah8=";
   };
 
-  pyproject = true;
-
-  build-system = with python3Packages; [ setuptools ];
+  build-system = [
+    python3Packages.setuptools
+  ];
 
-  # when updating, please ensure package version constraints stipulaed
-  # in setup.py are met
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
+    aiofiles
     cachetools
+    casbin
     click
     colorama
     cryptography
+    fastapi
     filelock
+    httpx
     jinja2
     jsonschema
     networkx
     packaging
     pandas
+    passlib
     pendulum
     prettytable
+    prometheus-client
     psutil
+    psycopg2-binary
+    pulp
+    pydantic
+    pyjwt
     python-dotenv
+    python-multipart
     pyyaml
-    pulp
     requests
     rich
+    setproctitle
+    sqlalchemy
+    sqlalchemy-adapter
     tabulate
     typing-extensions
+    uvicorn
     wheel
   ];
 
+  optional-dependencies = with python3Packages; {
+    all = [
+      awscli
+      azure-cli
+      azure-common
+      azure-core
+      azure-identity
+      azure-mgmt-compute
+      azure-mgmt-network
+      azure-storage-blob
+      boto3
+      botocore
+      casbin
+      colorama
+      cudo-compute
+      docker
+      google-api-python-client
+      google-cloud-storage
+      grpcio
+      ibm-cloud-sdk-core
+      ibm-cos-sdk
+      ibm-platform-services
+      ibm-vpc
+      kubernetes
+      msgraph-sdk
+      nebius
+      oci
+      passlib
+      protobuf
+      pydo
+      pyjwt
+      pyopenssl
+      pyvmomi
+      ray
+      runpod
+      sqlalchemy-adapter
+      vastai-sdk
+      websockets
+    ];
+    aws = [
+      awscli
+      boto3
+      botocore
+      colorama
+    ];
+    azure = [
+      azure-cli
+      azure-core
+      azure-identity
+      azure-mgmt-compute
+      azure-mgmt-network
+      azure-storage-blob
+      msgraph-sdk
+      ray
+    ];
+    cloudflare = [
+      awscli
+      boto3
+      botocore
+      colorama
+    ];
+    cudo = [
+      cudo-compute
+    ];
+    do = [
+      azure-common
+      azure-core
+      pydo
+    ];
+    docker = [
+      docker
+      ray
+    ];
+    gcp = [
+      google-api-python-client
+      google-cloud-storage
+      pyopenssl
+    ];
+    ibm = [
+      ibm-cloud-sdk-core
+      ibm-cos-sdk
+      ibm-platform-services
+      ibm-vpc
+      ray
+    ];
+    kubernetes = [
+      kubernetes
+      websockets
+    ];
+    nebius = [
+      awscli
+      boto3
+      botocore
+      colorama
+      nebius
+    ];
+    oci = [
+      oci
+      ray
+    ];
+    remote = [
+      grpcio
+      protobuf
+    ];
+    runpod = [
+      runpod
+    ];
+    scp = [
+      ray
+    ];
+    server = [
+      casbin
+      passlib
+      pyjwt
+      sqlalchemy-adapter
+    ];
+    ssh = [
+      kubernetes
+      websockets
+    ];
+    vast = [
+      vastai-sdk
+    ];
+    vsphere = [
+      pyvmomi
+    ];
+  };
+
+  pythonImportsCheck = [
+    "skypilot"
+  ];
+
   meta = {
     description = "Run LLMs and AI on any Cloud";
     longDescription = ''
@@ -52,9 +197,12 @@ python3Packages.buildPythonApplication rec {
       cloud, offering maximum cost savings, highest GPU availability, and
       managed execution.
     '';
-    homepage = "https://github.com/skypilot-org/skypilot";
+    homepage = "https://pypi.org/project/skypilot/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ seanrmurphy ];
+    maintainers = with lib.maintainers; [
+      seanrmurphy
+      carlthome
+    ];
     mainProgram = "sky";
   };
 }
