From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python312Packages.moto: 5.0.26 -> 5.0.28
Date: Sat, 15 Feb 2025 02:21:05 +0000
Message-ID: <382202.patch.39887b09505c@nixpkgs.nixlore.dev>
In-Reply-To: <382202@nixpkgs.nixlore.dev>
References: <382202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382202/commits/39887b09505c6dd0af476ff0efe75177617b5930
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/getmoto/moto/blob/5.0.28/CHANGELOG.md
---
 .../python-modules/moto/default.nix           | 227 +++++++++++++-----
 1 file changed, 173 insertions(+), 54 deletions(-)

diff --git a/pkgs/development/python-modules/moto/default.nix b/pkgs/development/python-modules/moto/default.nix
index 970791484b51..d824661a8bcd 100644
--- a/pkgs/development/python-modules/moto/default.nix
+++ b/pkgs/development/python-modules/moto/default.nix
@@ -9,15 +9,15 @@
   crc32c,
   cryptography,
   docker,
-  fetchPypi,
+  fetchFromGitHub,
   flask-cors,
   flask,
   freezegun,
   graphql-core,
   jinja2,
   joserfc,
-  jsondiff,
   jsonpath-ng,
+  jsonschema,
   multipart,
   openapi-spec-validator,
   py-partiql-parser,
@@ -37,17 +37,21 @@
 
 buildPythonPackage rec {
   pname = "moto";
-  version = "5.0.26";
+  version = "5.0.28";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-aCn1imcKCH58W2P4GDxrctZKFETkIMISJQtzJraakYM=";
+  src = fetchFromGitHub {
+    owner = "getmoto";
+    repo = "moto";
+    tag = version;
+    hash = "sha256-++kkPiI3AOTF+VlvPWhjhuiIjiHQPa3M0Nmh3+1PHSE=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+  ];
 
   dependencies = [
     boto3
@@ -64,56 +68,54 @@ buildPythonPackage rec {
   optional-dependencies = {
     all = [
       antlr4-python3-runtime
-      aws-xray-sdk
-      cfn-lint
-      docker
-      flask
-      flask-cors
-      graphql-core
       joserfc
-      jsondiff
       jsonpath-ng
-      multipart
+      docker
+      graphql-core
+      pyyaml
+      cfn-lint
+      jsonschema
       openapi-spec-validator
-      py-partiql-parser
       pyparsing
-      pyyaml
+      py-partiql-parser
+      aws-xray-sdk
       setuptools
+      multipart
     ];
     proxy = [
       antlr4-python3-runtime
-      aws-xray-sdk
-      cfn-lint
-      docker
-      graphql-core
       joserfc
-      jsondiff
       jsonpath-ng
-      multipart
+      docker
+      graphql-core
+      pyyaml
+      cfn-lint
       openapi-spec-validator
-      py-partiql-parser
       pyparsing
-      pyyaml
+      py-partiql-parser
+      aws-xray-sdk
       setuptools
+      multipart
     ];
     server = [
       antlr4-python3-runtime
-      aws-xray-sdk
-      cfn-lint
-      docker
-      flask
-      flask-cors
-      graphql-core
       joserfc
-      jsondiff
       jsonpath-ng
+      docker
+      graphql-core
+      pyyaml
+      cfn-lint
       openapi-spec-validator
-      py-partiql-parser
       pyparsing
-      pyyaml
+      py-partiql-parser
+      aws-xray-sdk
       setuptools
+      flask
+      flask-cors
     ];
-    cognitoidp = [ joserfc ];
+    acm = [ ];
+    acmpca = [ ];
+    amp = [ ];
     apigateway = [
       pyyaml
       joserfc
@@ -123,19 +125,53 @@ buildPythonPackage rec {
       pyyaml
       openapi-spec-validator
     ];
+    applicationautoscaling = [ ];
+    appsync = [
+      graphql-core
+    ];
+    athena = [ ];
+    autoscaling = [ ];
+    awslambda = [
+      docker
+    ];
+    awslambda_simple = [ ];
+    backup = [ ];
+    batch = [
+      docker
+    ];
+    batch_simple = [ ];
+    budgets = [ ];
+    ce = [ ];
     cloudformation = [
-      aws-xray-sdk
-      cfn-lint
+      joserfc
       docker
       graphql-core
-      joserfc
-      jsondiff
+      pyyaml
+      cfn-lint
       openapi-spec-validator
-      py-partiql-parser
       pyparsing
-      pyyaml
+      py-partiql-parser
+      aws-xray-sdk
       setuptools
     ];
+    cloudfront = [ ];
+    cloudtrail = [ ];
+    cloudwatch = [ ];
+    codebuild = [ ];
+    codecommit = [ ];
+    codepipeline = [ ];
+    cognitoidentity = [ ];
+    cognitoidp = [
+      joserfc
+    ];
+    comprehend = [ ];
+    config = [ ];
+    databrew = [ ];
+    datapipeline = [ ];
+    datasync = [ ];
+    dax = [ ];
+    dms = [ ];
+    ds = [ ];
     dynamodb = [
       docker
       py-partiql-parser
@@ -144,33 +180,116 @@ buildPythonPackage rec {
       docker
       py-partiql-parser
     ];
-    events = [ jsonpath-ng ];
-    glue = [ pyparsing ];
-    iotdata = [ jsondiff ];
+    ebs = [ ];
+    ec2 = [ ];
+    ec2instanceconnect = [ ];
+    ecr = [ ];
+    ecs = [ ];
+    efs = [ ];
+    eks = [ ];
+    elasticache = [ ];
+    elasticbeanstalk = [ ];
+    elastictranscoder = [ ];
+    elb = [ ];
+    elbv2 = [ ];
+    emr = [ ];
+    emrcontainers = [ ];
+    emrserverless = [ ];
+    es = [ ];
+    events = [
+      jsonpath-ng
+    ];
+    firehose = [ ];
+    forecast = [ ];
+    glacier = [ ];
+    glue = [
+      pyparsing
+    ];
+    greengrass = [ ];
+    guardduty = [ ];
+    iam = [ ];
+    inspector2 = [ ];
+    iot = [ ];
+    iotdata = [ ];
+    ivs = [ ];
+    kinesis = [ ];
+    kinesisvideo = [ ];
+    kinesisvideoarchivedmedia = [ ];
+    kms = [ ];
+    logs = [ ];
+    managedblockchain = [ ];
+    mediaconnect = [ ];
+    medialive = [ ];
+    mediapackage = [ ];
+    mediastore = [ ];
+    mediastoredata = [ ];
+    meteringmarketplace = [ ];
+    mq = [ ];
+    opsworks = [ ];
+    organizations = [ ];
+    panorama = [ ];
+    personalize = [ ];
+    pinpoint = [ ];
+    polly = [ ];
+    quicksight = [
+      jsonschema
+    ];
+    ram = [ ];
+    rds = [ ];
+    redshift = [ ];
+    redshiftdata = [ ];
+    rekognition = [ ];
+    resourcegroups = [ ];
     resourcegroupstaggingapi = [
-      cfn-lint
+      joserfc
       docker
       graphql-core
-      joserfc
-      jsondiff
+      pyyaml
+      cfn-lint
       openapi-spec-validator
-      py-partiql-parser
       pyparsing
-      pyyaml
+      py-partiql-parser
     ];
+    route53 = [ ];
+    route53resolver = [ ];
     s3 = [
       pyyaml
       py-partiql-parser
     ];
+    s3crc32c = [
+      pyyaml
+      py-partiql-parser
+      crc32c
+    ];
+    s3control = [ ];
+    sagemaker = [ ];
+    sdb = [ ];
+    scheduler = [ ];
+    secretsmanager = [ ];
+    servicediscovery = [ ];
+    servicequotas = [ ];
+    ses = [ ];
+    signer = [ ];
     sns = [ ];
+    sqs = [ ];
+    ssm = [
+      pyyaml
+    ];
+    ssoadmin = [ ];
     stepfunctions = [
       antlr4-python3-runtime
       jsonpath-ng
     ];
-    s3crc32c = [
-      pyyaml
-      py-partiql-parser
-      crc32c
+    sts = [ ];
+    support = [ ];
+    swf = [ ];
+    textract = [ ];
+    timestreamwrite = [ ];
+    transcribe = [ ];
+    wafv2 = [ ];
+    xray = [
+      aws-xray-sdk
+      setuptools
     ];
   };
 
@@ -181,7 +300,7 @@ buildPythonPackage rec {
     pytest-order
     pytest-xdist
     pytestCheckHook
-  ] ++ optional-dependencies.all;
+  ] ++ optional-dependencies.server;
 
   # Some tests depend on AWS credentials environment variables to be set.
   env.AWS_ACCESS_KEY_ID = "ak";
